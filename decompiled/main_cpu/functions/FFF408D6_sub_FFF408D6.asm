; ============================================================================
; Function: sub_FFF408D6
; Address:  0xFFF408D6 - 0xFFF4092C (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40722 (sub_FFF4070B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF41173 (sub_FFF41173) [Code_Near_Call]
; ============================================================================

sub_FFF408D6:
  ; XREF IN: 0xFFF40722(Code_Near_Call)
  FFF408D6  5F11              movu.w  r1, r1
  FFF408D8  FB52340A0000      mov.l   #byte_A34, r5  ; XREF OUT: 0x00000A34:byte_A34
  FFF408DE  6604              mov.l   #0, r4
  FFF408E0  C75255            mov.b   r2, 55h[r5]
  FFF408E3  9059              mov.w   r1, 2[r5]
  FFF408E5  F959271A24        mov.w   #241Ah, 4Eh[r5]
  FFF408EA  C75454            mov.b   r4, 54h[r5]
  FFF408ED  F9556508          mov.w   #8, 0CAh[r5]
  FFF408F1  C754C8            mov.b   r4, 0C8h[r5]
  FFF408F4  C75450            mov.b   r4, 50h[r5]
  FFF408F7  C75452            mov.b   r4, 52h[r5]
  FFF408FA  EF15              mov.l   r1, r5
  FFF408FC  FD7885E803        div     #3E8h, r5
  FFF40901  FB3236370000      mov.l   #byte_3736, r3  ; XREF OUT: 0x00003736:byte_3736
  FFF40907  85BC              mov.b   r4, 17h[r3]
  FFF40909  9334              mov.w   r4, 18h[r3]
  FFF4090B  86B4              mov.b   r4, 1Ah[r3]
  FFF4090D  E334              mov.l   r4, [r3]
  FFF4090F  A03C              mov.l   r4, 4[r3]
  FFF40911  A0B4              mov.l   r4, 8[r3]
  FFF40913  A0BC              mov.l   r4, 0Ch[r3]
  FFF40915  A134              mov.l   r4, 10h[r3]
  FFF40917  92B4              mov.w   r4, 14h[r3]
  FFF40919  5B54              movu.b  r5, r4
  FFF4091B  85B5              mov.b   r5, 16h[r3]
  FFF4091D  6134              cmp     #3, r4
  FFF4091F  2905              blt.b   loc_FFF40924  ; XREF OUT: 0xFFF40924:loc_FFF40924
  FFF40921  3CB602            mov.b   #2, 16h[r3]
loc_FFF40924:
  ; XREF IN: 0xFFF4091F(Code_Near_Jump)
  FFF40924  394F08            bsr.w   sub_FFF41173  ; XREF OUT: 0xFFF41173:sub_FFF41173
  FFF40927  FB1A672B          mov.l   #2B67h, r1
  FFF4092B  02                rts
