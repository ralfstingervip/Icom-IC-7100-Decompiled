; ============================================================================
; Function: sub_FFF44A42
; Address:  0xFFF44A42 - 0xFFF44A63 (size=33 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF44A2E (sub_FFF44A15) [Code_Near_Call]
;   <- 0xFFF499DA (sub_FFF499A6) [Code_Near_Call]
; ============================================================================

sub_FFF44A42:
  ; XREF IN: 0xFFF44A2E(Code_Near_Call), 0xFFF499DA(Code_Near_Call)
  FFF44A42  EF14              mov.l   r1, r4
  FFF44A44  FB126E370000      mov.l   #byte_376E, r1  ; XREF OUT: 0x0000376E:byte_376E
  FFF44A4A  5C15              movu.w  [r1], r5
  FFF44A4C  FB2242D1F8FF      mov.l   #unk_FFF8D142, r2  ; XREF OUT: 0xFFF8D142:unk_FFF8D142
  FFF44A52  FDA853            shar    #8, r5, r3
  FFF44A55  FC3745            xor     r4, r5
  FFF44A58  5B55              movu.b  r5, r5
  FFF44A5A  FED525            movu.w  [r5, r2], r5
  FFF44A5D  FC3753            xor     r5, r3
  FFF44A60  D313              mov.w   r3, [r1]
  FFF44A62  02                rts
