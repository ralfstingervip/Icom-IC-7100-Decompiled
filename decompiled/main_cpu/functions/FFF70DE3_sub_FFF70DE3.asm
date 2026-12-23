; ============================================================================
; Function: sub_FFF70DE3
; Address:  0xFFF70DE3 - 0xFFF70E79 (size=150 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF70C52 (sub_FFF70B3A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF70D83 (sub_FFF70D83) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF70DE3:
  ; XREF IN: 0xFFF70C52(Code_Near_Call)
  FFF70DE3  6E68              pushm   r6-r8
  FFF70DE5  5B18              movu.b  r1, r8
  FFF70DE7  EF85              mov.l   r8, r5
  FFF70DE9  FB72C02B0000      mov.l   #byte_2BC0, r7  ; XREF OUT: 0x00002BC0:byte_2BC0
  FFF70DEF  751514            mul     #14h, r5
  FFF70DF2  4B57              add     r5, r7
  FFF70DF4  5825              movu.b  [r2], r5
  FFF70DF6  FB1200E4C0C0      mov.l   #-3F3F1C00h, r1
  FFF70DFC  7625C000          and     #0C0h, r5
  FFF70E00  755540            cmp     #40h, r5 ; '@'
  FFF70E03  216C              bne.b   loc_FFF70E6F  ; XREF OUT: 0xFFF70E6F:loc_FFF70E6F
  FFF70E05  B1AD              movu.b  7[r2], r5
  FFF70E07  B224              movu.b  8[r2], r4
  FFF70E09  6D05              shll    #10h, r5
  FFF70E0B  6C84              shll    #8, r4
  FFF70E0D  5754              or      r5, r4
  FFF70E0F  552409            or      9[r2], r4
  FFF70E12  FB1200EBC0C0      mov.l   #-3F3F1500h, r1
  FFF70E18  7724FFFF3F        and     #3FFFFFh, r4
  FFF70E1D  2052              beq.b   loc_FFF70E6F  ; XREF OUT: 0xFFF70E6F:loc_FFF70E6F
  FFF70E1F  6CA4              shll    #0Ah, r4
  FFF70E21  7245FF03          add     #3FFh, r4, r5
  FFF70E25  F97602FF          mov.l   #-1, 8[r7]
  FFF70E29  A0FD              mov.l   r5, 0Ch[r7]
  FFF70E2B  B02D              movu.b  1[r2], r5
  FFF70E2D  EF81              mov.l   r8, r1
  FFF70E2F  D375              mov.w   r5, [r7]
  FFF70E31  B0A5              movu.b  2[r2], r5
  FFF70E33  FB62B22B0100      mov.l   #byte_12BB2, r6  ; XREF OUT: 0x00012BB2:byte_12BB2
  FFF70E39  751564            mul     #64h, r5 ; 'd'
  FFF70E3C  5F54              movu.w  r5, r4
  FFF70E3E  6214              add     #1, r4
  FFF70E40  63A4              mul     #0Ah, r4
  FFF70E42  907D              mov.w   r5, 2[r7]
  FFF70E44  A07C              mov.l   r4, 4[r7]
  FFF70E46  B3A5              movu.b  0Eh[r2], r5
  FFF70E48  4B86              add     r8, r6
  FFF70E4A  6A45              shar    #4, r5
  FFF70E4C  6435              and     #3, r5
  FFF70E4E  8475              mov.b   r5, 10h[r7]
  FFF70E50  0533FFFF          bsr.a   sub_FFF70D83  ; XREF OUT: 0xFFF70D83:sub_FFF70D83
  FFF70E54  B475              movu.b  10h[r7], r5
  FFF70E56  C361              mov.b   r1, [r6]
  FFF70E58  6105              cmp     #0, r5
  FFF70E5A  15                beq.s   loc_FFF70E5F  ; XREF OUT: 0xFFF70E5F:loc_FFF70E5F
  FFF70E5B  7811              bset    #1, r1
  FFF70E5D  C361              mov.b   r1, [r6]
loc_FFF70E5F:
  ; XREF IN: 0xFFF70E5A(Code_Near_Jump)
  FFF70E5F  FB52EA880000      mov.l   #byte_88EA, r5  ; XREF OUT: 0x000088EA:byte_88EA
  FFF70E65  6614              mov.l   #1, r4
  FFF70E67  FE1854            mov.w   r4, [r8, r5]
  FFF70E6A  6601              mov.l   #0, r1
  FFF70E6C  3F6803            rtsd    #0Ch, r6-r8
loc_FFF70E6F:
  ; XREF IN: 0xFFF70E03(Code_Near_Jump), 0xFFF70E1D(Code_Near_Jump)
  FFF70E6F  05D6F3FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF70E73  FB16F9            mov.l   #-7, r1
  FFF70E76  3F6803            rtsd    #0Ch, r6-r8
