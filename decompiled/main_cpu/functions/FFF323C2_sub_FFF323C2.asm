; ============================================================================
; Function: sub_FFF323C2
; Address:  0xFFF323C2 - 0xFFF32403 (size=65 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF324B5 (sub_FFF32491) [Code_Near_Call]
;   <- 0xFFF32570 (sub_FFF32554) [Code_Near_Call]
;   <- 0xFFF326C0 (sub_FFF3269A) [Code_Near_Call]
;   <- 0xFFF32719 (sub_FFF326D1) [Code_Near_Call]
;   <- 0xFFF559EF (sub_FFF559E7) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF1B4E3 (sub_FFF1B4E3) [Code_Near_Call]
; ============================================================================

sub_FFF323C2:
  ; XREF IN: 0xFFF324B5(Code_Near_Call), 0xFFF32570(Code_Near_Call), 0xFFF326C0(Code_Near_Call), 0xFFF32719(Code_Near_Call), 0xFFF559EF(Code_Near_Call)
  FFF323C2  6E69              pushm   r6-r9
  FFF323C4  C12102            mov.b   2[r2], [r1]
  FFF323C7  C5210101          mov.b   1[r2], 1[r1]
  FFF323CB  C42102            mov.b   [r2], 2[r1]
  FFF323CE  EF17              mov.l   r1, r7
  FFF323D0  B0B1              movu.b  2[r3], r1
  FFF323D2  EF38              mov.l   r3, r8
  FFF323D4  058485FE          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF323D8  EF19              mov.l   r1, r9
  FFF323DA  598101            movu.b  1[r8], r1
  FFF323DD  057B85FE          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF323E1  EF16              mov.l   r1, r6
  FFF323E3  5881              movu.b  [r8], r1
  FFF323E5  057385FE          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF323E9  EF13              mov.l   r1, r3
  FFF323EB  EF62              mov.l   r6, r2
  FFF323ED  7291D007          add     #7D0h, r9, r1
  FFF323F1  05F290FE          bsr.a   sub_FFF1B4E3  ; XREF OUT: 0xFFF1B4E3:sub_FFF1B4E3
  FFF323F5  80F9              mov.b   r1, 3[r7]
  FFF323F7  717104            add     #4, r7, r1
  FFF323FA  6633              mov.l   #3, r3
  FFF323FC  EF82              mov.l   r8, r2
  FFF323FE  7F8F              smovf
  FFF32400  3F6904            rtsd    #10h, r6-r9
