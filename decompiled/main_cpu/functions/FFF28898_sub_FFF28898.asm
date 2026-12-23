; ============================================================================
; Function: sub_FFF28898
; Address:  0xFFF28898 - 0xFFF288CC (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF285E0 (sub_FFF285D7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
; ============================================================================

sub_FFF28898:
  ; XREF IN: 0xFFF285E0(Code_Near_Call)
  FFF28898  B215              movu.b  8[r1], r5
  FFF2889A  755520            cmp     #20h, r5 ; ' '
  FFF2889D  2121              bne.b   loc_FFF288BE  ; XREF OUT: 0xFFF288BE:loc_FFF288BE
  FFF2889F  B21D              movu.b  9[r1], r5
  FFF288A1  755520            cmp     #20h, r5 ; ' '
  FFF288A4  211A              bne.b   loc_FFF288BE  ; XREF OUT: 0xFFF288BE:loc_FFF288BE
  FFF288A6  B295              movu.b  0Ah[r1], r5
  FFF288A8  755520            cmp     #20h, r5 ; ' '
  FFF288AB  2113              bne.b   loc_FFF288BE  ; XREF OUT: 0xFFF288BE:loc_FFF288BE
  FFF288AD  B29D              movu.b  0Bh[r1], r5
  FFF288AF  755520            cmp     #20h, r5 ; ' '
  FFF288B2  210C              bne.b   loc_FFF288BE  ; XREF OUT: 0xFFF288BE:loc_FFF288BE
  FFF288B4  6682              mov.l   #8, r2
  FFF288B6  05B42AFF          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF288BA  EF15              mov.l   r1, r5
  FFF288BC  2E0D              bra.b   loc_FFF288C9  ; XREF OUT: 0xFFF288C9:loc_FFF288C9
loc_FFF288BE:
  ; XREF IN: 0xFFF2889D(Code_Near_Jump), 0xFFF288A4(Code_Near_Jump), 0xFFF288AB(Code_Near_Jump), 0xFFF288B2(Code_Near_Jump)
  FFF288BE  6281              add     #8, r1
  FFF288C0  6642              mov.l   #4, r2
  FFF288C2  05A82AFF          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF288C6  711509            add     #9, r1, r5
loc_FFF288C9:
  ; XREF IN: 0xFFF288BC(Code_Near_Jump)
  FFF288C9  5B51              movu.b  r5, r1
  FFF288CB  02                rts
