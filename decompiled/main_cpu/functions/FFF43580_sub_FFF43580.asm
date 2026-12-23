; ============================================================================
; Function: sub_FFF43580
; Address:  0xFFF43580 - 0xFFF435AA (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BBD0 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF43580:
  ; XREF IN: 0xFFF1BBD0(Code_Near_Call)
  FFF43580  FB326BDB0000      mov.l   #byte_DB6B, r3  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF43586  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF4358C  6605              mov.l   #0, r5
  FFF4358E  C643B20503        mov.b   5B2h[r4], 3[r3]
  FFF43593  FB4200370000      mov.l   #byte_3700, r4  ; XREF OUT: 0x00003700:byte_3700
  FFF43599  D345              mov.w   r5, [r4]
  FFF4359B  FB4202370000      mov.l   #byte_3702, r4  ; XREF OUT: 0x00003702:byte_3702
  FFF435A1  D345              mov.w   r5, [r4]
  FFF435A3  D335              mov.w   r5, [r3]
  FFF435A5  80B5              mov.b   r5, 2[r3]
  FFF435A7  90B5              mov.w   r5, 4[r3]
  FFF435A9  02                rts
