; ============================================================================
; Function: sub_FFF356FF
; Address:  0xFFF356FF - 0xFFF35737 (size=56 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF03979 (sub_FFF047FC) [Code_Near_Call]
;   <- 0xFFF1BC59 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF35737 (sub_FFF35737) [Code_Near_Call]
; ============================================================================

sub_FFF356FF:
  ; XREF IN: 0xFFF03979(Code_Near_Call), 0xFFF1BC59(Code_Near_Call)
  FFF356FF  6E67              pushm   r6-r7
  FFF35701  FB72DFD40000      mov.l   #byte_D4DF, r7  ; XREF OUT: 0x0000D4DF:byte_D4DF
  FFF35707  EF71              mov.l   r7, r1
  FFF35709  392E00            bsr.w   sub_FFF35737  ; XREF OUT: 0xFFF35737:sub_FFF35737
  FFF3570C  FB622C340000      mov.l   #byte_342C, r6  ; XREF OUT: 0x0000342C:byte_342C
  FFF35712  D361              mov.w   r1, [r6]
  FFF35714  717108            add     #8, r7, r1
  FFF35717  392000            bsr.w   sub_FFF35737  ; XREF OUT: 0xFFF35737:sub_FFF35737
  FFF3571A  9069              mov.w   r1, 2[r6]
  FFF3571C  717110            add     #10h, r7, r1
  FFF3571F  391800            bsr.w   sub_FFF35737  ; XREF OUT: 0xFFF35737:sub_FFF35737
  FFF35722  90E1              mov.w   r1, 4[r6]
  FFF35724  717118            add     #18h, r7, r1
  FFF35727  391000            bsr.w   sub_FFF35737  ; XREF OUT: 0xFFF35737:sub_FFF35737
  FFF3572A  90E9              mov.w   r1, 6[r6]
  FFF3572C  717120            add     #20h, r7, r1 ; ' '
  FFF3572F  390800            bsr.w   sub_FFF35737  ; XREF OUT: 0xFFF35737:sub_FFF35737
  FFF35732  9161              mov.w   r1, 8[r6]
  FFF35734  3F6702            rtsd    #8, r6-r7
