; ============================================================================
; Function: sub_FFF24545
; Address:  0xFFF24545 - 0xFFF24564 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24502 (sub_FFF244AA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF68CCA (sub_FFF68CCA) [Code_Near_Call]
;   -> 0xFFF1CF3E (sub_FFF1CF3E) [Code_Near_Call]
; ============================================================================

sub_FFF24545:
  ; XREF IN: 0xFFF24502(Code_Near_Call)
  FFF24545  FB4243DA0000      mov.l   #byte_DA43, r4  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF2454B  B0C5              movu.b  2[r4], r5
  FFF2454D  6601              mov.l   #0, r1
  FFF2454F  755532            cmp     #32h, r5 ; '2'
  FFF24552  2911              blt.b   loc_FFF24563  ; XREF OUT: 0xFFF24563:loc_FFF24563
  FFF24554  05764704          bsr.a   sub_FFF68CCA  ; XREF OUT: 0xFFF68CCA:sub_FFF68CCA
  FFF24558  6101              cmp     #0, r1
  FFF2455A  1F                bne.s   loc_FFF24561  ; XREF OUT: 0xFFF24561:loc_FFF24561
  FFF2455B  6611              mov.l   #1, r1
  FFF2455D  05E189FF          bsr.a   sub_FFF1CF3E  ; XREF OUT: 0xFFF1CF3E:sub_FFF1CF3E
loc_FFF24561:
  ; XREF IN: 0xFFF2455A(Code_Near_Jump)
  FFF24561  6611              mov.l   #1, r1
loc_FFF24563:
  ; XREF IN: 0xFFF24552(Code_Near_Jump)
  FFF24563  02                rts
