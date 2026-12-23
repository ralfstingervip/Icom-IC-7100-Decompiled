; ============================================================================
; Function: sub_FFF061EB
; Address:  0xFFF061EB - 0xFFF06241 (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF06637 (sub_FFF0661A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFFFC226 (sub_FFFFC226) [Code_Near_Call]
;   -> 0xFFFFC163 (sub_FFFFC163) [Code_Near_Call]
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9DC44: 'ICOM3393D'
;   0xFFF9DC4E: 'ICOM3393I'
; ============================================================================

sub_FFF061EB:
  ; XREF IN: 0xFFF06637(Code_Near_Call)
  FFF061EB  6E67              pushm   r6-r7
  FFF061ED  6040              sub     #4, sp
  FFF061EF  EF17              mov.l   r1, r7
  FFF061F1  EF01              mov.l   sp, r1
  FFF061F3  0533600F          bsr.a   sub_FFFFC226  ; XREF OUT: 0xFFFFC226:sub_FFFFC226
  FFF061F7  6606              mov.l   #0, r6
  FFF061F9  6101              cmp     #0, r1
  FFF061FB  2141              bne.b   loc_FFF0623C  ; XREF OUT: 0xFFF0623C:loc_FFF0623C
  FFF061FD  6683              mov.l   #8, r3
  FFF061FF  EF74              mov.l   r7, r4
loc_FFF06201:
  ; XREF IN: 0xFFF06208(Code_Near_Jump)
  FFF06201  B04D              movu.b  1[r4], r5
  FFF06203  FD2045            mov.b   r5, [r4+]
  FFF06206  6013              sub     #1, r3
  FFF06208  21F9              bne.b   loc_FFF06201  ; XREF OUT: 0xFFF06201:loc_FFF06201
  FFF0620A  C40708            mov.b   4+var_4[sp], 8[r7]
  FFF0620D  FB2244DCF9FF      mov.l   #aIcom3393d, r2; "ICOM3393D"  ; XREF OUT: 0xFFF9DC44:aIcom3393d
  FFF06213  6693              mov.l   #9, r3
  FFF06215  EF71              mov.l   r7, r1
  FFF06217  054C5F0F          bsr.a   sub_FFFFC163  ; XREF OUT: 0xFFFFC163:sub_FFFFC163
  FFF0621B  6101              cmp     #0, r1
  FFF0621D  1D                bne.s   loc_FFF06222  ; XREF OUT: 0xFFF06222:loc_FFF06222
  FFF0621E  6616              mov.l   #1, r6
  FFF06220  2E15              bra.b   loc_FFF06235  ; XREF OUT: 0xFFF06235:loc_FFF06235
loc_FFF06222:
  ; XREF IN: 0xFFF0621D(Code_Near_Jump)
  FFF06222  FB224EDCF9FF      mov.l   #aIcom3393i, r2; "ICOM3393I"  ; XREF OUT: 0xFFF9DC4E:aIcom3393i
  FFF06228  6693              mov.l   #9, r3
  FFF0622A  EF71              mov.l   r7, r1
  FFF0622C  05375F0F          bsr.a   sub_FFFFC163  ; XREF OUT: 0xFFFFC163:sub_FFFFC163
  FFF06230  6101              cmp     #0, r1
  FFF06232  1A                bne.s   loc_FFF0623C  ; XREF OUT: 0xFFF0623C:loc_FFF0623C
  FFF06233  6626              mov.l   #2, r6
loc_FFF06235:
  ; XREF IN: 0xFFF06220(Code_Near_Jump)
  FFF06235  754155            mov.l   #55h, r1 ; 'U'
  FFF06238  0548600F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
loc_FFF0623C:
  ; XREF IN: 0xFFF061FB(Code_Near_Jump), 0xFFF06232(Code_Near_Jump)
  FFF0623C  EF61              mov.l   r6, r1
  FFF0623E  3F6703            rtsd    #0Ch, r6-r7
