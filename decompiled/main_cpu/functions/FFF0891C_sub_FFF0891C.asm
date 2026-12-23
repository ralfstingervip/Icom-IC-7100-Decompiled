; ============================================================================
; Function: sub_FFF0891C
; Address:  0xFFF0891C - 0xFFF08933 (size=23 bytes, chunks=1)
; ============================================================================

sub_FFF0891C:
  ; XREF IN: 0xFFF7DAC4(Data_Offset)
  FFF0891C  FB42F8AA0000      mov.l   #byte_AAF8, r4  ; XREF OUT: 0x0000AAF8:byte_AAF8
  FFF08922  5845              movu.b  [r4], r5
  FFF08924  6115              cmp     #1, r5
  FFF08926  1A                bne.s   loc_FFF08930  ; XREF OUT: 0xFFF08930:loc_FFF08930
  FFF08927  FB423A8A0000      mov.l   #byte_8A3A, r4  ; XREF OUT: 0x00008A3A:byte_8A3A
  FFF0892D  F84401            mov.b   #1, [r4]
loc_FFF08930:
  ; XREF IN: 0xFFF08926(Code_Near_Jump)
  FFF08930  6601              mov.l   #0, r1
  FFF08932  02                rts
