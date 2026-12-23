; ============================================================================
; Function: sub_FFF5C62F
; Address:  0xFFF5C62F - 0xFFF5C64A (size=27 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1C79C (sub_FFF1C774) [Code_Near_Call]
;   <- 0xFFF42FDF (sub_FFF42FC7) [Code_Near_Call]
; ============================================================================

sub_FFF5C62F:
  ; XREF IN: 0xFFF1C79C(Code_Near_Call), 0xFFF42FDF(Code_Near_Call)
  FFF5C62F  FB1227150100      mov.l   #byte_11527, r1  ; XREF OUT: 0x00011527:byte_11527
  FFF5C635  6693              mov.l   #9, r3
  FFF5C637  7542FF            mov.l   #-1, r2
  FFF5C63A  7F88              sstr.b
  FFF5C63C  FB1230150100      mov.l   #byte_11530, r1  ; XREF OUT: 0x00011530:byte_11530
  FFF5C642  66A3              mov.l   #0Ah, r3
  FFF5C644  7542FF            mov.l   #-1, r2
  FFF5C647  7F88              sstr.b
  FFF5C649  02                rts
