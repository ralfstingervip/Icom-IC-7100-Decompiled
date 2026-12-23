; ============================================================================
; Function: sub_FFF23636
; Address:  0xFFF23636 - 0xFFF23673 (size=61 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF23636:
  ; XREF IN: 0xFFF23619(Data_Offset)
  FFF23636  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF2363C  B251              movu.b  8[r5], r1
  FFF2363E  64F1              and     #0Fh, r1
  FFF23640  0539AEFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF23644  FB42FFD50000      mov.l   #byte_D5FF, r4  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF2364A  5844              movu.b  [r4], r4
  FFF2364C  6331              mul     #3, r1
  FFF2364E  4B14              add     r1, r4
  FFF23650  FB322574F9FF      mov.l   #unk_FFF97425, r3  ; XREF OUT: 0xFFF97425:unk_FFF97425
  FFF23656  FEC435            movu.b  [r4, r3], r5
  FFF23659  FB327EC10000      mov.l   #byte_C17E, r3  ; XREF OUT: 0x0000C17E:byte_C17E
  FFF2365F  FE0435            mov.b   r5, [r4, r3]
  FFF23662  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF23668  F056              bset    #6, [r5].b
  FFF2366A  F054              bset    #4, [r5].b
  FFF2366C  0579BDFE          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF23670  6631              mov.l   #3, r1
  FFF23672  02                rts
