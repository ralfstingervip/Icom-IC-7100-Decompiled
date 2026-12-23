; ============================================================================
; Function: sub_FFF34ED3
; Address:  0xFFF34ED3 - 0xFFF34F20 (size=77 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4347B (sub_FFF43463) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF43A56 (sub_FFF43A56) [Code_Near_Call]
; ============================================================================

sub_FFF34ED3:
  ; XREF IN: 0xFFF4347B(Code_Near_Call)
  FFF34ED3  0583EB00          bsr.a   sub_FFF43A56  ; XREF OUT: 0xFFF43A56:sub_FFF43A56
  FFF34ED7  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF34EDD  B1C5              movu.b  6[r4], r5
  FFF34EDF  6603              mov.l   #0, r3
  FFF34EE1  6105              cmp     #0, r5
  FFF34EE3  2110              bne.b   loc_FFF34EF3  ; XREF OUT: 0xFFF34EF3:loc_FFF34EF3
  FFF34EE5  6161              cmp     #6, r1
  FFF34EE7  200C              beq.b   loc_FFF34EF3  ; XREF OUT: 0xFFF34EF3:loc_FFF34EF3
  FFF34EE9  6171              cmp     #7, r1
  FFF34EEB  10                beq.s   loc_FFF34EF3  ; XREF OUT: 0xFFF34EF3:loc_FFF34EF3
  FFF34EEC  6191              cmp     #9, r1
  FFF34EEE  15                beq.s   loc_FFF34EF3  ; XREF OUT: 0xFFF34EF3:loc_FFF34EF3
  FFF34EEF  6181              cmp     #8, r1
  FFF34EF1  2126              bne.b   loc_FFF34F17  ; XREF OUT: 0xFFF34F17:loc_FFF34F17
loc_FFF34EF3:
  ; XREF IN: 0xFFF34EE3(Code_Near_Jump), 0xFFF34EE7(Code_Near_Jump), 0xFFF34EEB(Code_Near_Jump), 0xFFF34EEE(Code_Near_Jump)
  FFF34EF3  FB52ECB10000      mov.l   #byte_B1EC, r5  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF34EF9  B05C              movu.b  1[r5], r4
  FFF34EFB  755466            cmp     #66h, r4 ; 'f'
  FFF34EFE  2919              blt.b   loc_FFF34F17  ; XREF OUT: 0xFFF34F17:loc_FFF34F17
  FFF34F00  7554FF            cmp     #-1, r4
  FFF34F03  1C                bne.s   loc_FFF34F07  ; XREF OUT: 0xFFF34F07:loc_FFF34F07
  FFF34F04  7544FE            mov.l   #-2, r4
loc_FFF34F07:
  ; XREF IN: 0xFFF34F03(Code_Near_Jump)
  FFF34F07  71459A            add     #-66h, r4, r5
  FFF34F0A  5B55              movu.b  r5, r5
  FFF34F0C  7615FF00          mul     #0FFh, r5
  FFF34F10  FD78959800        divu    #98h, r5
  FFF34F15  EF53              mov.l   r5, r3
loc_FFF34F17:
  ; XREF IN: 0xFFF34EF1(Code_Near_Jump), 0xFFF34EFE(Code_Near_Jump)
  FFF34F17  FB52BED50000      mov.l   #byte_D5BE, r5  ; XREF OUT: 0x0000D5BE:byte_D5BE
  FFF34F1D  C353              mov.b   r3, [r5]
  FFF34F1F  02                rts
