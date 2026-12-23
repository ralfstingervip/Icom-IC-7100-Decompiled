; ============================================================================
; Function: sub_FFF08499
; Address:  0xFFF08499 - 0xFFF084DF (size=70 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF08479 (sub_FFF08471) [Code_Near_Call]
;   <- 0xFFF08490 (sub_FFF08488) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF0735C (sub_FFF0735C) [Code_Near_Call]
;   -> 0xFFF073EA (sub_FFF073EA) [Code_Near_Call]
; ============================================================================

sub_FFF08499:
  ; XREF IN: 0xFFF08479(Code_Near_Call), 0xFFF08490(Code_Near_Jump)
  FFF08499  6E67              pushm   r6-r7
  FFF0849B  6080              sub     #8, sp
  FFF0849D  EF13              mov.l   r1, r3
  FFF0849F  EF27              mov.l   r2, r7
  FFF084A1  FB22C6890000      mov.l   #byte_89C6, r2  ; XREF OUT: 0x000089C6:byte_89C6
  FFF084A7  EF01              mov.l   sp, r1
  FFF084A9  5B33              movu.b  r3, r3
  FFF084AB  39B1EE            bsr.w   sub_FFF0735C  ; XREF OUT: 0xFFF0735C:sub_FFF0735C
  FFF084AE  EF01              mov.l   sp, r1
  FFF084B0  710F04            add     #8+var_4, sp, r15
  FFF084B3  3937EF            bsr.w   sub_FFF073EA  ; XREF OUT: 0xFFF073EA:sub_FFF073EA
  FFF084B6  B105              movu.b  8+var_4[sp], r5
  FFF084B8  6626              mov.l   #2, r6
  FFF084BA  6105              cmp     #0, r5
  FFF084BC  211E              bne.b   loc_FFF084DA  ; XREF OUT: 0xFFF084DA:loc_FFF084DA
  FFF084BE  B109              movu.b  8+var_3[sp], r1
  FFF084C0  6606              mov.l   #0, r6
  FFF084C2  7F17              jsr     r7
  FFF084C4  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF084CA  F052              bset    #2, [r5].b
  FFF084CC  FB32ECB10000      mov.l   #byte_B1EC, r3  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF084D2  FB42C4B50000      mov.l   #byte_B5C4, r4  ; XREF OUT: 0x0000B5C4:byte_B5C4
  FFF084D8  D043              mov.w   [r4], [r3]
loc_FFF084DA:
  ; XREF IN: 0xFFF084BC(Code_Near_Jump)
  FFF084DA  EF61              mov.l   r6, r1
  FFF084DC  3F6704            rtsd    #10h, r6-r7
