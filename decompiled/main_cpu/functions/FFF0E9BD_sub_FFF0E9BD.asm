; ============================================================================
; Function: sub_FFF0E9BD
; Address:  0xFFF0E9BD - 0xFFF0E9E5 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0E9F3 (sub_FFF0E9E5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E82C (sub_FFF0E82C) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9829A: '* RTTY Encode/Decode *\r\n45bps BAUDOT\r\nMark/Shift=2125/170\r\n'
; ============================================================================

sub_FFF0E9BD:
  ; XREF IN: 0xFFF0E9F3(Code_Near_Call)
  FFF0E9BD  6E67              pushm   r6-r7
  FFF0E9BF  FB729A82F9FF      mov.l   #aRttyEncodeDeco, r7; "* RTTY Encode/Decode *\r\n45bps BAUDOT"...  ; XREF OUT: 0xFFF9829A:aRttyEncodeDeco
  FFF0E9C5  75463C            mov.l   #3Ch, r6 ; '<'
loc_FFF0E9C8:
  ; XREF IN: 0xFFF0E9D7(Code_Near_Jump)
  FFF0E9C8  FD3872            movu.b  [r7+], r2
  FFF0E9CB  6016              sub     #1, r6
  FFF0E9CD  7541FF            mov.l   #-1, r1
  FFF0E9D0  5B66              movu.b  r6, r6
  FFF0E9D2  395AFE            bsr.w   sub_FFF0E82C  ; XREF OUT: 0xFFF0E82C:sub_FFF0E82C
  FFF0E9D5  6106              cmp     #0, r6
  FFF0E9D7  21F1              bne.b   loc_FFF0E9C8  ; XREF OUT: 0xFFF0E9C8:loc_FFF0E9C8
  FFF0E9D9  FB420E8D0000      mov.l   #byte_8D0E, r4  ; XREF OUT: 0x00008D0E:byte_8D0E
  FFF0E9DF  F84401            mov.b   #1, [r4]
  FFF0E9E2  3F6702            rtsd    #8, r6-r7
