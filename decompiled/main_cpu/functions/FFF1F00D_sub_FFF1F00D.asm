; ============================================================================
; Function: sub_FFF1F00D
; Address:  0xFFF1F00D - 0xFFF1F036 (size=41 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF366FC (sub_FFF366FC) [Code_Near_Call]
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF366B6 (sub_FFF366B6) [Code_Near_Call]
; ============================================================================

sub_FFF1F00D:
  ; XREF IN: 0xFFF1EFF9(Data_Offset)
  FFF1F00D  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF1F013  5851              movu.b  [r5], r1
  FFF1F015  05E77601          bsr.a   sub_FFF366FC  ; XREF OUT: 0xFFF366FC:sub_FFF366FC
  FFF1F019  FB5200D60000      mov.l   #byte_D600, r5  ; XREF OUT: 0x0000D600:byte_D600
  FFF1F01F  EF13              mov.l   r1, r3
  FFF1F021  5851              movu.b  [r5], r1
  FFF1F023  6614              mov.l   #1, r4
  FFF1F025  6861              shlr    #6, r1
  FFF1F027  6602              mov.l   #0, r2
  FFF1F029  5B11              movu.b  r1, r1
  FFF1F02B  0533BCFF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF1F02F  05877601          bsr.a   sub_FFF366B6  ; XREF OUT: 0xFFF366B6:sub_FFF366B6
  FFF1F033  6601              mov.l   #0, r1
  FFF1F035  02                rts
