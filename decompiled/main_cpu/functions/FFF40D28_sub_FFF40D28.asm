; ============================================================================
; Function: sub_FFF40D28
; Address:  0xFFF40D28 - 0xFFF40D3B (size=124 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF40BFA (sub_FFF40B62) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF40D28..0xFFF40D3B ---
sub_FFF40D28:
  ; XREF IN: 0xFFF40BFA(Code_Near_Call)
  FFF40D28  FB52340A0000      mov.l   #byte_A34, r5  ; XREF OUT: 0x00000A34:byte_A34
  FFF40D2E  595353            movu.b  53h[r5], r3
  FFF40D31  FB222A370000      mov.l   #byte_372A, r2  ; XREF OUT: 0x0000372A:byte_372A
  FFF40D37  CF11              mov.b   r1, r1
  FFF40D39  2E86              bra.b   loc_FFF40CBF  ; XREF OUT: 0xFFF40CBF:loc_FFF40CBF
; --- Chunk 0xFFF40CBF..0xFFF40D28 ---
loc_FFF40CBF:
  ; XREF IN: 0xFFF40D39(Code_Near_Jump)
  FFF40CBF  5824              movu.b  [r2], r4
  FFF40CC1  CF11              mov.b   r1, r1
  FFF40CC3  6C14              shll    #1, r4
  FFF40CC5  64F4              and     #0Fh, r4
  FFF40CC7  EF2F              mov.l   r2, r15
  FFF40CC9  C324              mov.b   r4, [r2]
  FFF40CCB  6101              cmp     #0, r1
  FFF40CCD  2806              bge.b   loc_FFF40CD3  ; XREF OUT: 0xFFF40CD3:loc_FFF40CD3
  FFF40CCF  7804              bset    #0, r4
  FFF40CD1  C3F4              mov.b   r4, [r15]
loc_FFF40CD3:
  ; XREF IN: 0xFFF40CCD(Code_Near_Jump)
  FFF40CD3  59F501            movu.b  1[r15], r5
  FFF40CD6  6215              add     #1, r5
  FFF40CD8  C7F501            mov.b   r5, 1[r15]
  FFF40CDB  5B55              movu.b  r5, r5
  FFF40CDD  6145              cmp     #4, r5
  FFF40CDF  2948              blt.b   loc_FFF40D27  ; XREF OUT: 0xFFF40D27:loc_FFF40D27
  FFF40CE1  6601              mov.l   #0, r1
  FFF40CE3  C7F101            mov.b   r1, 1[r15]
  FFF40CE6  58F5              movu.b  [r15], r5
  FFF40CE8  FB2220CCF9FF      mov.l   #unk_FFF9CC20, r2  ; XREF OUT: 0xFFF9CC20:unk_FFF9CC20
  FFF40CEE  6C15              shll    #1, r5
  FFF40CF0  4B52              add     r5, r2
  FFF40CF2  DDF503            mov.w   6[r15], r5
  FFF40CF5  882C              mov.b   1[r2], r4
  FFF40CF7  060825            add     [r2].b, r5
  FFF40CFA  D7F503            mov.w   r5, 6[r15]
  FFF40CFD  DDF504            mov.w   8[r15], r5
  FFF40D00  5B33              movu.b  r3, r3
  FFF40D02  4B45              add     r4, r5
  FFF40D04  D7F504            mov.w   r5, 8[r15]
  FFF40D07  59F50A            movu.b  0Ah[r15], r5
  FFF40D0A  6215              add     #1, r5
  FFF40D0C  C7F50A            mov.b   r5, 0Ah[r15]
  FFF40D0F  5B55              movu.b  r5, r5
  FFF40D11  4735              cmp     r3, r5
  FFF40D13  2914              blt.b   loc_FFF40D27  ; XREF OUT: 0xFFF40D27:loc_FFF40D27
  FFF40D15  F9F50501          mov.w   #1, 0Ah[r15]
  FFF40D19  D5FF0301          mov.w   6[r15], 2[r15]
  FFF40D1D  D5FF0402          mov.w   8[r15], 4[r15]
  FFF40D21  D7F103            mov.w   r1, 6[r15]
  FFF40D24  D7F104            mov.w   r1, 8[r15]
loc_FFF40D27:
  ; XREF IN: 0xFFF40CDF(Code_Near_Jump), 0xFFF40D13(Code_Near_Jump)
  FFF40D27  02                rts
