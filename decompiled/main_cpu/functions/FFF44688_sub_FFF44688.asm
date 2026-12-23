; ============================================================================
; Function: sub_FFF44688
; Address:  0xFFF44688 - 0xFFF4470D (size=133 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF41C98 (sub_FFF4184B) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF45471 (sub_FFF45471) [Code_Near_Call]
;   -> 0xFFF6872F (sub_FFF6872F) [Code_Near_Call]
;   -> 0xFFF6871C (sub_FFF6871C) [Code_Near_Call]
;   -> 0xFFF445D2 (sub_FFF445D2) [Code_Near_Call]
;   -> 0xFFF445EC (sub_FFF445EC) [Code_Near_Call]
; ============================================================================

sub_FFF44688:
  ; XREF IN: 0xFFF41C98(Code_Near_Call)
  FFF44688  7EA6              push.l  r6
  FFF4468A  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF44690  594589            movu.b  89h[r4], r5
  FFF44693  6115              cmp     #1, r5
  FFF44695  17                beq.s   loc_FFF4469C  ; XREF OUT: 0xFFF4469C:loc_FFF4469C
  FFF44696  6125              cmp     #2, r5
  FFF44698  200E              beq.b   loc_FFF446A6  ; XREF OUT: 0xFFF446A6:loc_FFF446A6
  FFF4469A  2E5E              bra.b   loc_FFF446F8  ; XREF OUT: 0xFFF446F8:loc_FFF446F8
loc_FFF4469C:
  ; XREF IN: 0xFFF44695(Code_Near_Jump)
  FFF4469C  05D50D00          bsr.a   sub_FFF45471  ; XREF OUT: 0xFFF45471:sub_FFF45471
  FFF446A0  6101              cmp     #0, r1
  FFF446A2  214E              bne.b   loc_FFF446F0  ; XREF OUT: 0xFFF446F0:loc_FFF446F0
  FFF446A4  2E66              bra.b   loc_FFF4470A  ; XREF OUT: 0xFFF4470A:loc_FFF4470A
loc_FFF446A6:
  ; XREF IN: 0xFFF44698(Code_Near_Jump)
  FFF446A6  05894002          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF446AA  FB62BEDB0000      mov.l   #byte_DBBE, r6  ; XREF OUT: 0x0000DBBE:byte_DBBE
  FFF446B0  5865              movu.b  [r6], r5
  FFF446B2  6105              cmp     #0, r5
  FFF446B4  201A              beq.b   loc_FFF446CE  ; XREF OUT: 0xFFF446CE:loc_FFF446CE
  FFF446B6  6121              cmp     #2, r1
  FFF446B8  2113              bne.b   loc_FFF446CB  ; XREF OUT: 0xFFF446CB:loc_FFF446CB
  FFF446BA  FB52CAE90000      mov.l   #byte_E9CA, r5  ; XREF OUT: 0x0000E9CA:byte_E9CA
  FFF446C0  5855              movu.b  [r5], r5
  FFF446C2  755519            cmp     #19h, r5
  FFF446C5  2309              bltu.b  loc_FFF446CE  ; XREF OUT: 0xFFF446CE:loc_FFF446CE
  FFF446C7  05554002          bsr.a   sub_FFF6871C  ; XREF OUT: 0xFFF6871C:sub_FFF6871C
loc_FFF446CB:
  ; XREF IN: 0xFFF446B8(Code_Near_Jump)
  FFF446CB  F86400            mov.b   #0, [r6]
loc_FFF446CE:
  ; XREF IN: 0xFFF446B4(Code_Near_Jump), 0xFFF446C5(Code_Near_Jump)
  FFF446CE  05A30D00          bsr.a   sub_FFF45471  ; XREF OUT: 0xFFF45471:sub_FFF45471
  FFF446D2  6101              cmp     #0, r1
  FFF446D4  2036              beq.b   loc_FFF4470A  ; XREF OUT: 0xFFF4470A:loc_FFF4470A
  FFF446D6  5865              movu.b  [r6], r5
  FFF446D8  6105              cmp     #0, r5
  FFF446DA  2130              bne.b   loc_FFF4470A  ; XREF OUT: 0xFFF4470A:loc_FFF4470A
  FFF446DC  05534002          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF446E0  6111              cmp     #1, r1
  FFF446E2  2028              beq.b   loc_FFF4470A  ; XREF OUT: 0xFFF4470A:loc_FFF4470A
  FFF446E4  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF446EA  5845              movu.b  [r4], r5
  FFF446EC  6115              cmp     #1, r5
  FFF446EE  201C              beq.b   loc_FFF4470A  ; XREF OUT: 0xFFF4470A:loc_FFF4470A
loc_FFF446F0:
  ; XREF IN: 0xFFF446A2(Code_Near_Jump)
  FFF446F0  6601              mov.l   #0, r1
  FFF446F2  39E0FE            bsr.w   sub_FFF445D2  ; XREF OUT: 0xFFF445D2:sub_FFF445D2
  FFF446F5  3F6601            rtsd    #4, r6-r6
loc_FFF446F8:
  ; XREF IN: 0xFFF4469A(Code_Near_Jump)
  FFF446F8  6601              mov.l   #0, r1
  FFF446FA  FB62BEDB0000      mov.l   #byte_DBBE, r6  ; XREF OUT: 0x0000DBBE:byte_DBBE
  FFF44700  C361              mov.b   r1, [r6]
  FFF44702  39D0FE            bsr.w   sub_FFF445D2  ; XREF OUT: 0xFFF445D2:sub_FFF445D2
  FFF44705  6601              mov.l   #0, r1
  FFF44707  39E5FE            bsr.w   sub_FFF445EC  ; XREF OUT: 0xFFF445EC:sub_FFF445EC
loc_FFF4470A:
  ; XREF IN: 0xFFF446A4(Code_Near_Jump), 0xFFF446D4(Code_Near_Jump), 0xFFF446DA(Code_Near_Jump), 0xFFF446E2(Code_Near_Jump), 0xFFF446EE(Code_Near_Jump)
  FFF4470A  3F6601            rtsd    #4, r6-r6
