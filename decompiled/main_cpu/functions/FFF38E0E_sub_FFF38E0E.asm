; ============================================================================
; Function: sub_FFF38E0E
; Address:  0xFFF38E0E - 0xFFF38E21 (size=19 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF38E0E:
  ; XREF IN: 0xFFF38E25(Data_Offset)
  FFF38E0E  39D0E5            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF38E11  6603              mov.l   #0, r3
  FFF38E13  FB2248E6F2FF      mov.l   #sub_FFF2E648, r2  ; XREF OUT: 0xFFF2E648:sub_FFF2E648
  FFF38E19  EF34              mov.l   r3, r4
  FFF38E1B  66C1              mov.l   #0Ch, r1
  FFF38E1D  045081FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
