; ============================================================================
; Function: sub_FFF286A0
; Address:  0xFFF286A0 - 0xFFF286B3 (size=19 bytes, chunks=1)
; Strings referenced (1):
;   0xFFF9BEF4: 'Auto Repeater Set                                                 USB Serial Set(Temporary)                                         Repeater Control                                                  Voice Error Display                                               Digital Carrier sense ON                                          Digital Carrier sense OFF                                         DV Check Mode                                                     '
; ============================================================================

sub_FFF286A0:
  FFF286A0  3CEF01            mov.b   #1, 1Fh[r6]
  FFF286A3  EF71              mov.l   r7, r1
  FFF286A5  FB22F4BEF9FF      mov.l   #aAutoRepeaterSe, r2; "Auto Repeater Set                      "...  ; XREF OUT: 0xFFF9BEF4:aAutoRepeaterSe
  FFF286AB  754342            mov.l   #42h, r3 ; 'B'
  FFF286AE  7F8F              smovf
  FFF286B0  3F6702            rtsd    #8, r6-r7
