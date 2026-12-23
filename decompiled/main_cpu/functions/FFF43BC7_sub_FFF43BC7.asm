; ============================================================================
; Function: sub_FFF43BC7
; Address:  0xFFF43BC7 - 0xFFF43C4F (size=160 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF43BC1 (sub_FFF43BC1) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF4DE55 (sub_FFF4DE55) [Code_Near_Call]
;   -> 0xFFF4DE11 (sub_FFF4DE11) [Code_Near_Call]
;   -> 0xFFF4DE1B (sub_FFF4DE1B) [Code_Near_Call]
;   -> 0xFFF44F8B (sub_FFF44F8B) [Code_Near_Call]
;   -> 0xFFF44FA2 (sub_FFF44FA2) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF43BC7..0xFFF43C4F ---
sub_FFF43BC7:
  ; XREF IN: 0xFFF43BC1(Code_Near_Call)
  FFF43BC7  7EA6              push.l  r6
  FFF43BC9  FB52E0E90000      mov.l   #byte_E9E0, r5  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF43BCF  F453              btst    #3, [r5].b
  FFF43BD1  2016              beq.b   loc_FFF43BE7  ; XREF OUT: 0xFFF43BE7:loc_FFF43BE7
  FFF43BD3  FB4280DB0000      mov.l   #byte_DB80, r4  ; XREF OUT: 0x0000DB80:byte_DB80
  FFF43BD9  5845              movu.b  [r4], r5
  FFF43BDB  752557            and     #57h, r5 ; 'W'
  FFF43BDE  753550            or      #50h, r5 ; 'P'
  FFF43BE1  6575              or      #7, r5
  FFF43BE3  C345              mov.b   r5, [r4]
  FFF43BE5  2E44              bra.b   loc_FFF43C29  ; XREF OUT: 0xFFF43C29:loc_FFF43C29
loc_FFF43BE7:
  ; XREF IN: 0xFFF43BD1(Code_Near_Jump)
  FFF43BE7  FB6280DB0000      mov.l   #byte_DB80, r6  ; XREF OUT: 0x0000DB80:byte_DB80
  FFF43BED  F06F              bclr    #7, [r6].b
  FFF43BEF  0566A200          bsr.a   sub_FFF4DE55  ; XREF OUT: 0xFFF4DE55:sub_FFF4DE55
  FFF43BF3  6101              cmp     #0, r1
  FFF43BF5  1C                bne.s   loc_FFF43BF9  ; XREF OUT: 0xFFF43BF9:loc_FFF43BF9
  FFF43BF6  F06E              bclr    #6, [r6].b
  FFF43BF8  0B                bra.s   loc_FFF43BFB  ; XREF OUT: 0xFFF43BFB:loc_FFF43BFB
loc_FFF43BF9:
  ; XREF IN: 0xFFF43BF5(Code_Near_Jump)
  FFF43BF9  F066              bset    #6, [r6].b
loc_FFF43BFB:
  ; XREF IN: 0xFFF43BF8(Code_Near_Jump)
  FFF43BFB  0516A200          bsr.a   sub_FFF4DE11  ; XREF OUT: 0xFFF4DE11:sub_FFF4DE11
  FFF43BFF  7C01              btst    #0, r1
  FFF43C01  FCF462            bmgeu   #5, [r6].b
  FFF43C04  0517A200          bsr.a   sub_FFF4DE1B  ; XREF OUT: 0xFFF4DE1B:sub_FFF4DE1B
  FFF43C08  7C01              btst    #0, r1
  FFF43C0A  FCEC62            bmgeu   #3, [r6].b
  FFF43C0D  5865              movu.b  [r6], r5
  FFF43C0F  7625F800          and     #0F8h, r5
  FFF43C13  C365              mov.b   r5, [r6]
  FFF43C15  FB527FDB0000      mov.l   #byte_DB7F, r5  ; XREF OUT: 0x0000DB7F:byte_DB7F
  FFF43C1B  F456              btst    #6, [r5].b
  FFF43C1D  200C              beq.b   loc_FFF43C29  ; XREF OUT: 0xFFF43C29:loc_FFF43C29
  FFF43C1F  5865              movu.b  [r6], r5
  FFF43C21  7625F800          and     #0F8h, r5
  FFF43C25  6565              or      #6, r5
  FFF43C27  C365              mov.b   r5, [r6]
loc_FFF43C29:
  ; XREF IN: 0xFFF43BE5(Code_Near_Jump), 0xFFF43C1D(Code_Near_Jump)
  FFF43C29  FB5280DB0000      mov.l   #byte_DB80, r5  ; XREF OUT: 0x0000DB80:byte_DB80
  FFF43C2F  5851              movu.b  [r5], r1
  FFF43C31  055A1300          bsr.a   sub_FFF44F8B  ; XREF OUT: 0xFFF44F8B:sub_FFF44F8B
  FFF43C35  FB5281DB0000      mov.l   #byte_DB81, r5  ; XREF OUT: 0x0000DB81:byte_DB81
  FFF43C3B  5851              movu.b  [r5], r1
  FFF43C3D  05651300          bsr.a   sub_FFF44FA2  ; XREF OUT: 0xFFF44FA2:sub_FFF44FA2
  FFF43C41  FB5282DB0000      mov.l   #byte_DB82, r5  ; XREF OUT: 0x0000DB82:byte_DB82
  FFF43C47  5851              movu.b  [r5], r1
  FFF43C49  7EB6              pop     r6
  FFF43C4B  046F1300          bra.a   loc_FFF44FBA  ; XREF OUT: 0xFFF44FBA:loc_FFF44FBA
; --- Chunk 0xFFF44FBA..0xFFF44FD2 ---
loc_FFF44FBA:
  ; XREF IN: 0xFFF43C4B(Code_Near_Jump)
  FFF44FBA  FB3267DC0000      mov.l   #byte_DC67, r3  ; XREF OUT: 0x0000DC67:byte_DC67
  FFF44FC0  5B11              movu.b  r1, r1
  FFF44FC2  453102            cmp     2[r3], r1
  FFF44FC5  200C              beq.b   loc_FFF44FD1  ; XREF OUT: 0xFFF44FD1:loc_FFF44FD1
  FFF44FC7  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44FCD  F055              bset    #5, [r5].b
  FFF44FCF  80B1              mov.b   r1, 2[r3]
loc_FFF44FD1:
  ; XREF IN: 0xFFF44FC5(Code_Near_Jump)
  FFF44FD1  02                rts
