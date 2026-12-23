; ============================================================================
; Function: sub_FFF17EDE
; Address:  0xFFF17EDE - 0xFFF17F05 (size=39 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF17EAE (sub_FFF17E1C) [Code_Near_Call]
;   <- 0xFFF17FF9 (sub_FFF17DE2) [Code_Near_Call]
; ============================================================================

sub_FFF17EDE:
  ; XREF IN: 0xFFF17EAE(Code_Near_Call), 0xFFF17FF9(Code_Near_Call)
  FFF17EDE  FB52D02C0000      mov.l   #byte_2CD0, r5  ; XREF OUT: 0x00002CD0:byte_2CD0
  FFF17EE4  5C54              movu.w  [r5], r4
  FFF17EE6  5B11              movu.b  r1, r1
  FFF17EE8  FF3514            mul     r1, r4, r5
  FFF17EEB  FB42D42C0000      mov.l   #byte_2CD4, r4  ; XREF OUT: 0x00002CD4:byte_2CD4
  FFF17EF1  D345              mov.w   r5, [r4]
  FFF17EF3  FB52EA360000      mov.l   #byte_36EA, r5  ; XREF OUT: 0x000036EA:byte_36EA
  FFF17EF9  3D5200            mov.w   #0, 4[r5]
  FFF17EFC  FB525EA80000      mov.l   #byte_A85E, r5  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF17F02  F052              bset    #2, [r5].b
  FFF17F04  02                rts
