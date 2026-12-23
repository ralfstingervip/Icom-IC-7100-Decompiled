; ============================================================================
; Function: sub_FFF34CA3
; Address:  0xFFF34CA3 - 0xFFF34CF1 (size=78 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF36C91 (sub_FFF36C71) [Code_Near_Call]
;   <- 0xFFF3A830 (sub_FFF3A7FA) [Code_Near_Call]
;   <- 0xFFF43755 (sub_FFF43730) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF43A56 (sub_FFF43A56) [Code_Near_Call]
;   -> 0xFFF34C79 (sub_FFF34C79) [Code_Near_Call]
; ============================================================================

sub_FFF34CA3:
  ; XREF IN: 0xFFF36C91(Code_Near_Call), 0xFFF3A830(Code_Near_Call), 0xFFF43755(Code_Near_Call)
  FFF34CA3  05B3ED00          bsr.a   sub_FFF43A56  ; XREF OUT: 0xFFF43A56:sub_FFF43A56
  FFF34CA7  6171              cmp     #7, r1
  FFF34CA9  15                beq.s   loc_FFF34CAE  ; XREF OUT: 0xFFF34CAE:loc_FFF34CAE
  FFF34CAA  6181              cmp     #8, r1
  FFF34CAC  2144              bne.b   loc_FFF34CF0  ; XREF OUT: 0xFFF34CF0:loc_FFF34CF0
loc_FFF34CAE:
  ; XREF IN: 0xFFF34CA9(Code_Near_Jump)
  FFF34CAE  39CBFF            bsr.w   sub_FFF34C79  ; XREF OUT: 0xFFF34C79:sub_FFF34C79
  FFF34CB1  5C12              movu.w  [r1], r2
  FFF34CB3  FB32BED50000      mov.l   #byte_D5BE, r3  ; XREF OUT: 0x0000D5BE:byte_D5BE
  FFF34CB9  5835              movu.b  [r3], r5
  FFF34CBB  06C91203          add     6[r1].uw, r2
  FFF34CBF  B81C              movu.w  2[r1], r4
  FFF34CC1  FD74452A          max     #2Ah, r5 ; '*'
  FFF34CC5  5B53              movu.b  r5, r3
  FFF34CC7  5F22              movu.w  r2, r2
  FFF34CC9  06C91404          add     8[r1].uw, r4
  FFF34CCD  755355            cmp     #55h, r3 ; 'U'
  FFF34CD0  2815              bge.b   loc_FFF34CE5  ; XREF OUT: 0xFFF34CE5:loc_FFF34CE5
  FFF34CD2  5F44              movu.w  r4, r4
  FFF34CD4  FF0542            sub     r4, r2, r5
  FFF34CD7  7134D6            add     #-2Ah, r3, r4
  FFF34CDA  5B44              movu.b  r4, r4
  FFF34CDC  4F45              mul     r4, r5
  FFF34CDE  FD74952B          divu    #2Bh, r5 ; '+'
  FFF34CE2  FF0452            sub     r5, r2, r4
loc_FFF34CE5:
  ; XREF IN: 0xFFF34CD0(Code_Near_Jump)
  FFF34CE5  FDC645            shll    #6, r4, r5
  FFF34CE8  FB423C340000      mov.l   #byte_343C, r4  ; XREF OUT: 0x0000343C:byte_343C
  FFF34CEE  91CD              mov.w   r5, 0Eh[r4]
loc_FFF34CF0:
  ; XREF IN: 0xFFF34CAC(Code_Near_Jump)
  FFF34CF0  02                rts
