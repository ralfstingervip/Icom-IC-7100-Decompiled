; ============================================================================
; Function: sub_FFF212F5
; Address:  0xFFF212F5 - 0xFFF21333 (size=62 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0A5D0 (sub_FFF0A5A9) [Code_Near_Call]
;   <- 0xFFF2171B (sub_FFF216C7) [Code_Near_Call]
; ============================================================================

sub_FFF212F5:
  ; XREF IN: 0xFFF0A5D0(Code_Near_Call), 0xFFF2171B(Code_Near_Call)
  FFF212F5  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF212FB  5A45B105          movu.b  5B1h[r4], r5
  FFF212FF  FB32B1C20000      mov.l   #byte_C2B1, r3  ; XREF OUT: 0x0000C2B1:byte_C2B1
  FFF21305  6105              cmp     #0, r5
  FFF21307  200D              beq.b   loc_FFF21314  ; XREF OUT: 0xFFF21314:loc_FFF21314
  FFF21309  B03D              movu.b  1[r3], r5
  FFF2130B  6125              cmp     #2, r5
  FFF2130D  2125              bne.b   loc_FFF21332  ; XREF OUT: 0xFFF21332:loc_FFF21332
  FFF2130F  3C3100            mov.b   #0, 1[r3]
  FFF21312  2E18              bra.b   loc_FFF2132A  ; XREF OUT: 0xFFF2132A:loc_FFF2132A
loc_FFF21314:
  ; XREF IN: 0xFFF21307(Code_Near_Jump)
  FFF21314  5835              movu.b  [r3], r5
  FFF21316  6125              cmp     #2, r5
  FFF21318  211A              bne.b   loc_FFF21332  ; XREF OUT: 0xFFF21332:loc_FFF21332
  FFF2131A  FB520AAB0000      mov.l   #byte_AB0A, r5  ; XREF OUT: 0x0000AB0A:byte_AB0A
  FFF21320  5854              movu.b  [r5], r4
  FFF21322  7554FF            cmp     #-1, r4
  FFF21325  1B                bne.s   loc_FFF21328  ; XREF OUT: 0xFFF21328:loc_FFF21328
  FFF21326  6604              mov.l   #0, r4
loc_FFF21328:
  ; XREF IN: 0xFFF21325(Code_Near_Jump)
  FFF21328  C334              mov.b   r4, [r3]
loc_FFF2132A:
  ; XREF IN: 0xFFF21312(Code_Near_Jump)
  FFF2132A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF21330  F055              bset    #5, [r5].b
loc_FFF21332:
  ; XREF IN: 0xFFF2130D(Code_Near_Jump), 0xFFF21318(Code_Near_Jump)
  FFF21332  02                rts
