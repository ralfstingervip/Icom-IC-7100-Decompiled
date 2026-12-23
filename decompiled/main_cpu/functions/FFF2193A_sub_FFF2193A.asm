; ============================================================================
; Function: sub_FFF2193A
; Address:  0xFFF2193A - 0xFFF21955 (size=27 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3EBF0 (sub_FFF3EBF0) [Code_Near_Call]
;   -> 0xFFF229AE (sub_FFF229AE) [Code_Near_Call]
; ============================================================================

sub_FFF2193A:
  ; XREF IN: 0xFFF218FD(Data_Offset)
  FFF2193A  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF21940  F84401            mov.b   #1, [r4]
  FFF21943  05ADD201          bsr.a   sub_FFF3EBF0  ; XREF OUT: 0xFFF3EBF0:sub_FFF3EBF0
  FFF21947  FB42C2C20000      mov.l   #byte_C2C2, r4  ; XREF OUT: 0x0000C2C2:byte_C2C2
  FFF2194D  DC41              mov.w   [r4], r1
  FFF2194F  395F10            bsr.w   sub_FFF229AE  ; XREF OUT: 0xFFF229AE:sub_FFF229AE
  FFF21952  6631              mov.l   #3, r1
  FFF21954  02                rts
