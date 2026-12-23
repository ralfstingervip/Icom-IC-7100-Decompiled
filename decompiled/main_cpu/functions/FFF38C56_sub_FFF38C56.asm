; ============================================================================
; Function: sub_FFF38C56
; Address:  0xFFF38C56 - 0xFFF38C6A (size=20 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF38C56:
  ; XREF IN: 0xFFF38C6E(Data_Offset)
  FFF38C56  3988E7            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF38C59  6603              mov.l   #0, r3
  FFF38C5B  FB225EB0F2FF      mov.l   #sub_FFF2B05E, r2  ; XREF OUT: 0xFFF2B05E:sub_FFF2B05E
  FFF38C61  EF34              mov.l   r3, r4
  FFF38C63  75414B            mov.l   #4Bh, r1 ; 'K'
  FFF38C66  040783FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
