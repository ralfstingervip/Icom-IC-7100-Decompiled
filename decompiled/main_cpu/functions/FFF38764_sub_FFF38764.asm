; ============================================================================
; Function: sub_FFF38764
; Address:  0xFFF38764 - 0xFFF38777 (size=19 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF38764:
  ; XREF IN: 0xFFF3877B(Data_Offset)
  FFF38764  397AEC            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF38767  6603              mov.l   #0, r3
  FFF38769  FB225487F3FF      mov.l   #sub_FFF38754, r2  ; XREF OUT: 0xFFF38754:sub_FFF38754
  FFF3876F  EF34              mov.l   r3, r4
  FFF38771  6661              mov.l   #6, r1
  FFF38773  04FA87FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
