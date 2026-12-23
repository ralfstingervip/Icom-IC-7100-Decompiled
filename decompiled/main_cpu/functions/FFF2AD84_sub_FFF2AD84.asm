; ============================================================================
; Function: sub_FFF2AD84
; Address:  0xFFF2AD84 - 0xFFF2ADDD (size=89 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF07EDB (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF21DCC (sub_FFF21D6D) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF2ADFE (sub_FFF2ADFE) [Code_Near_Call]
;   -> 0xFFF3EF15 (sub_FFF3EF15) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Jump]
; ============================================================================

sub_FFF2AD84:
  ; XREF IN: 0xFFF07EDB(Code_Near_Call), 0xFFF21DCC(Code_Near_Call)
  FFF2AD84  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2AD8A  B94D              movu.w  0Ah[r4], r5
  FFF2AD8C  FB3209D40000      mov.l   #byte_D409, r3  ; XREF OUT: 0x0000D409:byte_D409
  FFF2AD92  8039              mov.b   r1, 1[r3]
  FFF2AD94  755516            cmp     #16h, r5
  FFF2AD97  1F                bne.s   loc_FFF2AD9E  ; XREF OUT: 0xFFF2AD9E:loc_FFF2AD9E
  FFF2AD98  6611              mov.l   #1, r1
  FFF2AD9A  05BFD9FF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
loc_FFF2AD9E:
  ; XREF IN: 0xFFF2AD97(Code_Near_Jump)
  FFF2AD9E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2ADA4  F054              bset    #4, [r5].b
  FFF2ADA6  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2ADAC  F5564A            btst    #6, 4Ah[r5].b
  FFF2ADAF  202D              beq.b   loc_FFF2ADDC  ; XREF OUT: 0xFFF2ADDC:loc_FFF2ADDC
  FFF2ADB1  FB3209D40000      mov.l   #byte_D409, r3  ; XREF OUT: 0x0000D409:byte_D409
  FFF2ADB7  5831              movu.b  [r3], r1
  FFF2ADB9  394500            bsr.w   sub_FFF2ADFE  ; XREF OUT: 0xFFF2ADFE:sub_FFF2ADFE
  FFF2ADBC  05594101          bsr.a   sub_FFF3EF15  ; XREF OUT: 0xFFF3EF15:sub_FFF3EF15
  FFF2ADC0  05ABB403          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF2ADC4  05AF4304          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF2ADC8  052EDB03          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF2ADCC  05DD92FE          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF2ADD0  05961701          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF2ADD4  05AE1701          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF2ADD8  04D01701          bra.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
loc_FFF2ADDC:
  ; XREF IN: 0xFFF2ADAF(Code_Near_Jump)
  FFF2ADDC  02                rts
