; ============================================================================
; Function: sub_FFF57BD6
; Address:  0xFFF57BD6 - 0xFFF57BF7 (size=33 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5C176 (sub_FFF5C13E) [Code_Near_Call]
;   <- 0xFFF5C786 (sub_FFF5C73E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1B32C (sub_FFF1B32C) [Code_Near_Jump]
; ============================================================================

sub_FFF57BD6:
  ; XREF IN: 0xFFF5C176(Code_Near_Call), 0xFFF5C786(Code_Near_Call)
  FFF57BD6  5B44              movu.b  r4, r4
  FFF57BD8  5B33              movu.b  r3, r3
  FFF57BDA  75544E            cmp     #4Eh, r4 ; 'N'
  FFF57BDD  210D              bne.b   loc_FFF57BEA  ; XREF OUT: 0xFFF57BEA:loc_FFF57BEA
  FFF57BDF  755345            cmp     #45h, r3 ; 'E'
  FFF57BE2  1D                bne.s   loc_FFF57BE7  ; XREF OUT: 0xFFF57BE7:loc_FFF57BE7
  FFF57BE3  6603              mov.l   #0, r3
  FFF57BE5  2E0E              bra.b   loc_FFF57BF3  ; XREF OUT: 0xFFF57BF3:loc_FFF57BF3
loc_FFF57BE7:
  ; XREF IN: 0xFFF57BE2(Code_Near_Jump)
  FFF57BE7  6613              mov.l   #1, r3
  FFF57BE9  0A                bra.s   loc_FFF57BF3  ; XREF OUT: 0xFFF57BF3:loc_FFF57BF3
loc_FFF57BEA:
  ; XREF IN: 0xFFF57BDD(Code_Near_Jump)
  FFF57BEA  755345            cmp     #45h, r3 ; 'E'
  FFF57BED  1C                bne.s   loc_FFF57BF1  ; XREF OUT: 0xFFF57BF1:loc_FFF57BF1
  FFF57BEE  6623              mov.l   #2, r3
  FFF57BF0  0B                bra.s   loc_FFF57BF3  ; XREF OUT: 0xFFF57BF3:loc_FFF57BF3
loc_FFF57BF1:
  ; XREF IN: 0xFFF57BED(Code_Near_Jump)
  FFF57BF1  6633              mov.l   #3, r3
loc_FFF57BF3:
  ; XREF IN: 0xFFF57BE5(Code_Near_Jump), 0xFFF57BE9(Code_Near_Jump), 0xFFF57BF0(Code_Near_Jump)
  FFF57BF3  043937FC          bra.a   sub_FFF1B32C  ; XREF OUT: 0xFFF1B32C:sub_FFF1B32C
