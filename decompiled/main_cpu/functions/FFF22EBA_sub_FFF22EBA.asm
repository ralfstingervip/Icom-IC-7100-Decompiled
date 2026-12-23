; ============================================================================
; Function: sub_FFF22EBA
; Address:  0xFFF22EBA - 0xFFF22ECD (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22EBA:
  ; XREF IN: 0xFFF7F5EC(Data_Offset)
  FFF22EBA  FB22CD2EF2FF      mov.l   #sub_FFF22ECD, r2  ; XREF OUT: 0xFFF22ECD:sub_FFF22ECD
  FFF22EC0  6604              mov.l   #0, r4
  FFF22EC2  754325            mov.l   #25h, r3 ; '%'
  FFF22EC5  EF21              mov.l   r2, r1
  FFF22EC7  3989BD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22ECA  6611              mov.l   #1, r1
  FFF22ECC  02                rts
